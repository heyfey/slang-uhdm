module top(input logic b, output logic [7:0] o);
  localparam logic [7:0] A = 8'hA0;
  function automatic logic [7:0] f(input logic x);
    return $unsigned(A + x);
  endfunction
  assign o = f(b);
endmodule
