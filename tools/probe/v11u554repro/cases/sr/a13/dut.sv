// an unpacked struct parameter relayed two hops
module leaf #(parameter type T = int, parameter T C = '{default: 0}) (output logic [31:0] o);
  assign o = C.a;
endmodule
typedef struct { int a; int b; } us_t;
module mid #(parameter us_t C = '{a: 0, b: 0}) (output logic [31:0] o);
  leaf #(.T(us_t), .C(C)) u (.o(o));
endmodule
module dut (output logic [31:0] o);
  localparam us_t L = '{a: 3, b: 4};
  mid #(.C(L)) m (.o(o));
endmodule
