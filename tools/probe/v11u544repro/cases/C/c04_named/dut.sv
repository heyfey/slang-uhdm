module dut (input logic [7:0] a, b, output logic [7:0] o);
  if (1) begin : g
    function automatic logic [7:0] f(logic [7:0] x, logic [7:0] y);
      return x - y;
    endfunction
    assign o = f(.y(b), .x(a));
  end
endmodule
