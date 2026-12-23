module dut (input logic [7:0] d, output logic o);
  always_comb begin
    logic [2:0] e;
    e = 3'b0;
    o = 1'b0;
    if (d[7]) begin
      e[0] = d[0];
      if (e != 3'b0) o = 1'b1;
    end
  end
endmodule
