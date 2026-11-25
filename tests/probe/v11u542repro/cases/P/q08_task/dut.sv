package sp;
  typedef enum logic [3:0] { A = 4'd8, B = 4'd2, C } e_t;
endpackage
package kp;
  task automatic t(input sp::e_t s, output logic [3:0] o);
    if (s == sp::A) o = sp::B;
    else o = 4'h0;
  endtask
endpackage
module dut (input sp::e_t s, output logic [3:0] o);
  always_comb kp::t(s, o);
endmodule
