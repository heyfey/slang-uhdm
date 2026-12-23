package pb;
  parameter int N = 3;
  parameter int K = 4;
endpackage
package pc;
  import pb::N;
  export pb::N;
endpackage
module dut(output int o);
  if (1) begin : g
    import pc::N;
    assign o = N;
  end
endmodule
