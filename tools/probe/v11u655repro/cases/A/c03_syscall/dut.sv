package pk;
  typedef struct packed {
    logic [7:0] hi;
    logic [3:0] lo;
  } cfg_t;
  function automatic logic [3:0] two(); return 4'h2; endfunction
  localparam cfg_t CFG = '{hi: 8'd9, lo: $bits(logic [1:0])};
endpackage
module dut import pk::*; #(parameter cfg_t C = CFG) (output logic o);
  logic [7:C.lo] vv;
  assign vv = 0;
  assign o = vv[7];
endmodule
