package pk;
  typedef struct packed {
    logic [7:0] hi;
    logic [3:0] lo;
  } cfg_t;
  localparam cfg_t CFG = '{hi: 8'd9, lo: 4'h2};
endpackage
module dut import pk::*; #(parameter cfg_t C = CFG) (output logic o);
  function automatic logic fl(input logic i); logic [7:C.lo] t; t = {6{i}}; return t[7]; endfunction
  assign o = fl(1'b1);
endmodule
