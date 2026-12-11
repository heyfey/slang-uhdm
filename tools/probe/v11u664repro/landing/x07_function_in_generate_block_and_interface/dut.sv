interface ifc;
  function automatic int f(input signed b);
    return b;
  endfunction
endinterface
module top(input logic [2:0] a, output logic [31:0] o [3]);
  ifc u ();
  for (genvar i = 0; i < 3; i++) begin : g
    function automatic int f(input signed b, input signed [1:0] c);
      return b + c;
    endfunction
    assign o[i] = f(a[i], 2'd1) + u.f(a[i]);
  end
endmodule
