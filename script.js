(function () {
  "use strict";

  var topbarTitle = document.getElementById("topbarTitle");
  var panels = Array.prototype.slice.call(document.querySelectorAll(".panel"));
  var tabs = Array.prototype.slice.call(document.querySelectorAll(".tab"));

  function switchTab(name) {
    panels.forEach(function (panel) {
      var isActive = panel.id === "panel-" + name;
      panel.classList.toggle("active", isActive);
      if (isActive) {
        topbarTitle.textContent = panel.dataset.title || "";
      }
    });
    tabs.forEach(function (tab) {
      tab.classList.toggle("active", tab.dataset.tab === name);
    });
  }

  tabs.forEach(function (tab) {
    tab.addEventListener("click", function () {
      switchTab(tab.dataset.tab);
    });
  });

  Array.prototype.slice
    .call(document.querySelectorAll("[data-goto]"))
    .forEach(function (el) {
      el.addEventListener("click", function () {
        switchTab(el.dataset.goto);
      });
    });

  // "Try It" demo: a tiny fake multi-screen app with real browser
  // history, so the left-edge swipe-back gesture and the on-screen
  // "AssistiveTouch" button both genuinely work, no setup required.
  var parentOf = {
    "detail-1": "list",
    "detail-2": "list",
    "detail-3": "list",
    "sub-1": "detail-1",
    "sub-2": "detail-2",
    "sub-3": "detail-3",
  };

  var demoScreens = Array.prototype.slice.call(
    document.querySelectorAll(".demo-screen"),
  );
  var currentDemoScreen = "list";

  function renderDemo() {
    var parent = parentOf[currentDemoScreen];
    demoScreens.forEach(function (screen) {
      var id = screen.dataset.screen;
      screen.classList.toggle("current", id === currentDemoScreen);
      screen.classList.toggle("behind", id === parent);
    });
  }

  function openDemo(id) {
    history.pushState({ demo: id }, "", "#" + id);
    currentDemoScreen = id;
    renderDemo();
  }

  Array.prototype.slice
    .call(document.querySelectorAll("[data-open]"))
    .forEach(function (el) {
      el.addEventListener("click", function () {
        openDemo(el.dataset.open);
      });
    });

  var assistiveTouchBtn = document.getElementById("assistiveTouchBtn");
  if (assistiveTouchBtn) {
    assistiveTouchBtn.addEventListener("click", function () {
      history.back();
    });
  }

  window.addEventListener("popstate", function (event) {
    currentDemoScreen = (event.state && event.state.demo) || "list";
    renderDemo();
  });

  history.replaceState({ demo: "list" }, "");
  renderDemo();
  switchTab("home");

  if ("serviceWorker" in navigator) {
    window.addEventListener("load", function () {
      navigator.serviceWorker.register("sw.js").catch(function () {});
    });
  }
})();
