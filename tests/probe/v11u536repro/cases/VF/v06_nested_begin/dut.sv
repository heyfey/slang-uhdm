module top(input logic [3:0] a, output logic [3:0] y);
  function automatic logic [3:0] f(logic [3:0] x);
    logic [3:0] r;
    begin : blk
      localparam int A = 2;
      r = x + A;
    end
    return r;
  endfunction
  assign y = f(a);
endmodule
