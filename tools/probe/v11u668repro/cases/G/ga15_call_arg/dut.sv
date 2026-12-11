module child(input logic [3:0] a, output logic y);
  assign y = ^a;
endmodule
module top(output logic [1:0] z);
  function automatic logic [3:0] f(input logic [3:0] x); return x; endfunction
  for (genvar i = 0; i < 2; i++) begin : g
    child u(.a(f(i[3:0])), .y(z[i]));
  end
endmodule
