// v848 grid X: a value no 64-bit signed integer holds, where the exporter reads numbers from text
module top(output logic o);
  parameter logic [127:0] P = 128'h1_0000_0000_0000_0000;
  if (P > 5) begin : g
    assign o = 1'b1;
  end else begin : h
    assign o = 1'b0;
  end
endmodule
