module top(input logic [3:0] a, output logic [3:0] y);
  function automatic logic [3:0] f(logic [3:0] x);
    localparam int A = 2;
    logic [3:0] r;
    r = x;
    if (x > 4'd3) begin
      r = x - A;
    end
    return r;
  endfunction
  assign y = f(a);
endmodule
