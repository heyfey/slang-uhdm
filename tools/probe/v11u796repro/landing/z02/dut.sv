package p0;
  typedef logic signed [3:0] s0_t;
  typedef s0_t s1_t;
  typedef bit [1:0][3:0] m0_t;
  typedef m0_t m1_t;
  parameter s1_t PS = -4'sd2;
  parameter m1_t PM = 8'h3c;
  parameter s1_t PT = 4'sd1;
endpackage
package p1;
  import p0::*;
  parameter s1_t Q1 = PS;
endpackage
interface bus;
  import p0::*;
  logic [3:0] v;
  assign v = PS;
endinterface
module top (output logic [7:0] o);
  import p1::*;
  bus b0 ();
  if (1) begin : g
    import p0::PM;
    logic [7:0] w;
    assign w = PM;
  end
  assign o = g.w + Q1;
endmodule
