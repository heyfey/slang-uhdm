package pk;
  localparam logic [7:0] T [2] = '{8'h98, 8'hf3};
  localparam logic [7:0] V = 8'h5a;
  function automatic logic [7:0] f(logic [7:0] b, logic [7:0] m [2]);
    return b ^ m[0] ^ m[1];
  endfunction
  function automatic logic [7:0] g(logic [7:0] b, logic [7:0] m);
    return b ^ m;
  endfunction
endpackage
module top import pk::*; #(parameter bit E = 1) (input logic [7:0] a, output logic [7:0] y);
  if (E) begin : g
    assign y = f(a, T);
  end else begin : h
    assign y = a;
  end
endmodule
