module top (input logic [1:0] a, output logic [1:0] y);
  if (1) begin : g
    localparam int L = 2;
    function automatic logic [L-1:0] f(logic [L-1:0] bits);
      return bits;
    endfunction
    assign y = f(a);
  end
endmodule
