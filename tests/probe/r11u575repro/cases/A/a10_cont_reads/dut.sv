// pass 575 grid A cell a10_cont_reads
module sub #(parameter int S = 1)(output logic [4:0] y);
  function automatic [2:0] F(input [2:0] d);
    F = 0;
    F[0] = d[0];
  endfunction
  localparam [2:0] C = F(3'b101);
  assign y = C;
endmodule
module dut(output logic [4:0] y);
  sub u(y);
endmodule
