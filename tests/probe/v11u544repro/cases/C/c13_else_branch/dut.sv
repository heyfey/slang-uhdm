module dut #(parameter bit E = 0) (input logic [7:0] a, output logic [7:0] o);
  if (E) begin : g
    assign o = a;
  end else begin : h
    function automatic logic [7:0] f(logic [7:0] x, logic [7:0] y);
      return x & y;
    endfunction
    assign o = f(a, 8'h0f);
  end
endmodule
