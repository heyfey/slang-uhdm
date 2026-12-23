module cnt #(parameter int Width = 2) (output logic [3:0] o);
  localparam int NumCnt = 2;
  logic [NumCnt-1:0][Width-1:0] f;
  assign f = '0;
  assign o = f;
endmodule
module top (output logic [3:0] o);
  if (0) begin : g
    cnt #(.Width(2)) u(.o(o));
  end else begin : h
    assign o = 4'h1;
  end
endmodule
