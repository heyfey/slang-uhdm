module dut #(parameter type T = logic [7:0]) (input logic [7:0] d, output logic [7:0] y);
  function automatic T inv(T d);
    return ~d;
  endfunction
  assign y = inv(d);
endmodule
