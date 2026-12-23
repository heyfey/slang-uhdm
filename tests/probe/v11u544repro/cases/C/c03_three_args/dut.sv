module dut (input logic [7:0] a, b, output logic [7:0] o);
  if (1) begin : g
    function automatic logic [7:0] f(logic [7:0] x, logic [7:0] y, logic [7:0] z);
      return x + y + z;
    endfunction
    assign o = f(a, b, 8'd3);
  end
endmodule
