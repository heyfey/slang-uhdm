// § pasteRunRunningLayout803
`define W(n) n``'d5
module top(output logic [7:0] o);
  always_comb begin
    o = `W(8) + 8'd1;
  end
endmodule
