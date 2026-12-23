package pk;
  typedef struct packed {
    logic [7:0] hi;
    logic [3:0] lo;
  } cfg_t;
  localparam cfg_t CFG = '{hi: 8'd9, lo: 4'h2};
endpackage
module sub import pk::*; #(parameter cfg_t C = CFG) (input logic [7:C.lo] a, output logic o);
  assign o = a[7];
endmodule
module dut import pk::*; (output logic o, p);
  localparam cfg_t K1 = '{hi: 8'd9, lo: 4'h1};
  localparam cfg_t K2 = '{hi: 8'd9, lo: 4'h3};
  sub #(.C(K1)) u (.a('0), .o(o));
  sub #(.C(K2)) v (.a('0), .o(p));
endmodule
