interface sel #(parameter type T = logic [7:0]);
  function automatic T inv(T d);
    return ~d;
  endfunction
endinterface
module dut(input logic [7:0] d, output logic [7:0] y);
  sel u();
  assign y = u.inv(d);
endmodule
