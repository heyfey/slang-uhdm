typedef struct packed {logic [3:0] a; logic [3:0] b;} s_t;
module sub(input s_t d [4], output logic o);
  assign o = 1'b0;
endmodule

module top(output logic o);
  sub u0(.d('{default: 8'h1}), .o(o));
endmodule
