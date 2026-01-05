# Additional clean files
cmake_minimum_required(VERSION 3.16)

if("${CONFIG}" STREQUAL "" OR "${CONFIG}" STREQUAL "Debug")
  file(REMOVE_RECURSE
  "CMakeFiles/perfer_autogen.dir/AutogenUsed.txt"
  "CMakeFiles/perfer_autogen.dir/ParseCache.txt"
  "perfer_autogen"
  )
endif()
