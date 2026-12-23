module dut (input logic [7:0] a, output logic [7:0] o);
  if (1) begin : g
    function automatic logic [7:0] f(logic [7:0] x = 8'd1, logic [7:0] y = 8'd7);
      return x + y;
    endfunction
    assign o = f(, a);
  end
endmodule
