interface ifc;
  logic [3:0] d;
  function automatic logic [3:0] f(logic [3:0] x);
    localparam int A = 2;
    localparam logic [3:0] B = 4'h3;
    return x + A + B;
  endfunction
endinterface
module top(input logic [3:0] a, output logic [3:0] y);
  ifc i();
  assign y = i.f(a);
endmodule
