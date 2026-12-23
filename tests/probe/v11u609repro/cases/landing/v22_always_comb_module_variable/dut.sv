module dut (input logic [7:0] d, output logic o);
  logic [2:0] e;
  always_comb begin
    e = 3'b0;
    e[0] = d[0];
    if (e != 3'b0) o = 1'b1;
    else o = 1'b0;
  end
endmodule
