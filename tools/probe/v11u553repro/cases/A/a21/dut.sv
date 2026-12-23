// call inside an operation on the cont_assign Rhs
module dut (output logic [1:0] y, output logic [3:0] z);
  function automatic logic [1:0] f(logic [1:0] g);
    logic [1:0] d;
    d[1] = g[0];
    d[0] = g[1];
    return d;
  endfunction
  assign y = ~f(2'b10);
  assign z = {f(2'b10), 2'b00};
endmodule
