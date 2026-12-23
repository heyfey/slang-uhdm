package p;
  localparam logic [63:0] Q = 64'h1_0000_0001;
  typedef struct packed {
    logic [1023:0] big;
    logic          one;
  } s_t;
  localparam s_t C1 = '{big: 1024'(signed'({8'hff})), one: 1'b1};
endpackage
module dut #(parameter p::s_t A = p::C1) (output logic [1023:0] o);
  assign o = A.big;
endmodule
