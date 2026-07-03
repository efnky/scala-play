ThisBuild / scalaVersion := "2.13.16"

lazy val root = (project in file("."))
  .enablePlugins(PlayScala)
  .settings(
    name := "scala-play",
    version := "1.0.0",
    libraryDependencies += guice
  )
