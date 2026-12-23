`define rd(T) \
begin \
  res#(T) __tmp__; \
  __tmp__ = null; \
end
`define bi(X) \
begin \
  `rd(int) X \
end
