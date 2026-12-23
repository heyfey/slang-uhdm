module dut(input logic [7:0] a, output logic [7:0] z);
  function automatic logic [7:0] f(logic [7:0] p);
    var [7:0] x;
    x = p;
    return x;
  endfunction
  assign z = f(a);
endmodule
