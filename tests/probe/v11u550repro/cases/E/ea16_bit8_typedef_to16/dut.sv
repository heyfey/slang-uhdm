// v11u550 E/ea16_bit8_typedef_to16
module top(output bit [15:0] o, output logic [7:0] o2);
  typedef enum bit [7:0] {X = 8'hF0, Y} e_t;
  assign o = Y;
  assign o2 = X;
endmodule
