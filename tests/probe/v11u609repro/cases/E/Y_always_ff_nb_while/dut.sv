module dut(input logic [7:0] d, output logic [2:0] o);
  logic [2:0] r;
  always @(posedge d[7]) begin
    logic [2:0] e;
    r = 3'b0;
    begin
      e[0] = d[1];
      while (e != r) r = r + 1;
    end
  end
  assign o = r;
endmodule
