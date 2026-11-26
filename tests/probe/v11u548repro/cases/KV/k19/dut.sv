module dut (input logic [7:0] a,
            output logic [$bits(logic
                                [7:0])-1:0] p);
  assign p = a;
endmodule
