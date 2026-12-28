// v848 grid X: a value no 64-bit signed integer holds, where the exporter reads numbers from text
module top(output logic [7:0] o);
  localparam longint unsigned U = 64'd18446744073709551615;
  typedef logic [7:0] t_t;
  t_t m [4];
  assign o = m[U % 4];
endmodule
