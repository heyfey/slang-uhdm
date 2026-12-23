module dut(input logic [1:0] in, output logic [1:0] out);
  typedef enum logic [1:0] { IDLE, RUN, DONE } st_t;
  st_t cur;
  function automatic st_t nxt(input st_t s);
    return st_t'(s + 2'd1);
  endfunction
  assign cur = st_t'(in);
  assign out = nxt(cur);
endmodule
