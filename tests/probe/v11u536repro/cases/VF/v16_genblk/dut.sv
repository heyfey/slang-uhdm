module top(input logic [3:0] a, output logic [3:0] y);
  if (1) begin : g
    function automatic logic [3:0] f(logic [3:0] x);
      localparam int A = 1;
      logic [3:0] r;
      r = x + A;
      return r;
    endfunction
    assign y = f(a);
  end
endmodule
