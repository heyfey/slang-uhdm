module dut(input logic [7:0] d, output logic [2:0] o);
  logic [2:0] r;
  initial begin
    logic [2:0] e;
    r = 3'b0;
    if (d[0]) begin
      e[0] = d[1];
      case (e) 3'd1: r = 3'b1; default: r = 3'b0; endcase
    end
  end
  assign o = r;
endmodule
