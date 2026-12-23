package p1;
  parameter logic [1:0] C0 = 2'b01;
  parameter logic [3:0] X = {C0, 2'b11};
endpackage
module dut (output logic [3:0] o);
  for (genvar k = 0; k < 4; k++) begin : g
    assign o[k] = p1::X[k];
  end
endmodule
