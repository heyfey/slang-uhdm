interface ifc;
  function automatic int f(input int a, input int b = 2);
    return a - b;
  endfunction
endinterface
module sub(ifc i, output logic [31:0] y);
  assign y = i.f(1, 2);
endmodule
module top(output logic [31:0] y);
  ifc i();
  sub u(.i(i), .y(y));
endmodule
