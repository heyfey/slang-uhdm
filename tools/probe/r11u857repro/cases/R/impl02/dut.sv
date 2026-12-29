// IMPLNET (Verilator t_gate_implicit): golden mints no implicit net for
// `n3`, a bufif1 input terminal and a module's positional connection
module mx(output y, input a, input b);
  assign y = a ^ b;
endmodule
module top(output o, input a, input b);
  bufif1 I2 (o, n3, 1'b1);
  mx I3 (n3, a, b);
endmodule
