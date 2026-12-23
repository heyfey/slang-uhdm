// a $unit:: signed vector typedef and an int typedef on ports
typedef logic signed [7:0] s8_t;
typedef int i_t;
module dut(input $unit::s8_t a, input $unit::i_t b, output $unit::s8_t z, output $unit::i_t y);
  assign z = a;
  assign y = b;
endmodule
