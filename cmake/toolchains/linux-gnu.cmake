set(CMAKE_HOST_SYSTEM_NAME "Linux")
set(CMAKE_C_COMPILER /usr/bin/gcc)
set(CMAKE_CXX_COMPILER /usr/bin/g++)
set(CMAKE_Fortran_COMPILER /usr/bin/gfortran)

find_program(NVCC_EXECUTABLE nvcc HINTS ENV CUDA_HOME ENV CUDA_PATH /usr/local/cuda PATH_SUFFIXES bin)

if(NVCC_EXECUTABLE)
  set(CMAKE_CUDA_COMPILER "${NVCC_EXECUTABLE}")
  set(CMAKE_CUDA_ARCHITECTURES all CACHE STRING "CUDA architectures to compile for")
  set(CMAKE_CUDA_HOST_COMPILER ${CMAKE_CXX_COMPILER})
endif()
