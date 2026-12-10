package pk;
  typedef struct packed {
    logic [7:0] hi;
    logic [3:0] lo;
  } cfg_t;
  localparam cfg_t CFG = '{hi: 8'd9, lo: 4'h2};
endpackage
module sub import pk::*; #(parameter cfg_t C = CFG) (output logic o);
  logic [7:C.lo] vv;
  assign vv = 0;
  assign o = vv[7];
endmodule
module dut import pk::*; (output logic o);
  localparam cfg_t K = '{hi: 8'd7, lo: 4'd1};
  sub #(.C(K)) u (.o(o));
endmodule
