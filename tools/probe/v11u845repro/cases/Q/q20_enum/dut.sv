typedef enum logic [7:0] {A = 0, B = 1} e_t;
module sub(input e_t d [4], output logic o);
  assign o = 1'b0;
endmodule

module top(output logic o);
  sub u0(.d('{default: B}), .o(o));
endmodule
