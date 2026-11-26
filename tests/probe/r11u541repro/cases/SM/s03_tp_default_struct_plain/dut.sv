// rank 33 control: a struct default whose members name no type parameter (pass 107's face).
module dut #(
    parameter type rule_t = struct packed { logic [3:0] idx; logic [7:0] a; }
) (input rule_t r, output logic [3:0] o);
  assign o = r.idx;
endmodule
