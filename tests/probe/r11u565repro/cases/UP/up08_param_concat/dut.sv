// a $unit:: parameter in a concatenation and a ternary
localparam logic [1:0] K = 2'b10;
module dut(input logic s, output logic [3:0] z);
  assign z = s ? {$unit::K, 2'b01} : {2'b00, $unit::K};
endmodule
