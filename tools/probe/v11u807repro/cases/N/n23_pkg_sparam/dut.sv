package pk;
  parameter logic signed [7:0] P = 8'sb11111111;
endpackage
module dut(output logic [7:0] o);
  assign o = pk::P + 8'b00000001;
endmodule
