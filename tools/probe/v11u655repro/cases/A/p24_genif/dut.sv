package pk;
  typedef struct packed {
    logic [7:0] hi;
    logic [3:0] lo;
  } cfg_t;
  localparam cfg_t CFG = '{hi: 8'd9, lo: 4'h2};
endpackage
module dut import pk::*; #(parameter cfg_t C = CFG) (output logic o);
  if (C.hi > 0) begin : gi
    logic [7:C.lo] x;
    assign x = 0;
  end
  assign o = gi.x[7];
endmodule
