(defproject selectscript "0.2.0-SNAPSHOT"
  :description "SelectScript compiler and REPL for the SandhillSkipper VM"

  :url "https://github.com/andre-dietrich/SelectScriptC"

  :license {:name "Eclipse Public License"
            :url "http://www.eclipse.org/legal/epl-v10.html"}

  :min-lein-version "2.9.0"

  :dependencies [[org.clojure/clojure       "1.12.4"]
                 [org.clojure/tools.cli     "1.1.230"]
                 [org.antlr/antlr4-runtime  "4.13.2"]
                 [clojure-term-colors       "0.1.0"]
                 [org.webbitserver/webbit   "0.4.15"]
                 [net.java.dev.jna/jna      "5.15.0"]]

  ;; the native VM (libS2.so) is copied by `make lib` to native/<os>-<arch>/
  :resource-paths ["native"]
  :native-path "runtime"

  ;; ANTLR 4.13 requires Java 11 or newer
  :javac-options ["--release" "11" "-Xlint:-options"]

  :java-source-paths ["src/antlr" "src/java"]

  :jvm-opts ["-Djna.library.path=./runtime"]

  :profiles {:uberjar {:aot :all}}

  :aot  [selectscript.core]
  :main selectscript.core)
