module dut(input logic [3:0] a, output logic [3:0] y);
  function automatic logic [3:0] f(input logic [3:0] x);
    (* inner *) begin
      f = x ^ 4'h5;
    end
  endfunction
  assign y = f(a);
endmodule
