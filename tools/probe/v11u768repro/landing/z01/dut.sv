package p;
  typedef enum int { OFF = 0, LOW = 100, HIGH = 300 } verb_t;
  typedef enum bit [1:0] { RED, GREEN, BLUE } col_t;
  class rep;
    function int lvl(verb_t v, col_t c);
      return 0;
    endfunction
    task say(verb_t v);
    endtask
  endclass
  function int g(verb_t v);
    return 1;
  endfunction
endpackage
function automatic int uf(p::verb_t v);
  p::rep r;
  int k;
  r = new;
  k = r.lvl(p::LOW, p::BLUE);
  if (v == p::HIGH) k = p::g(p::OFF);
  case (v)
    p::LOW: k = 1;
    default: k = 2;
  endcase
  return (v > p::LOW) ? k : 3;
endfunction
task automatic ut(p::verb_t v);
  p::rep r;
  r = new;
  r.say(p::HIGH);
  if (v != p::OFF) r.say(v);
endtask
class env;
  p::verb_t lim = p::LOW;
  function int f(p::col_t c);
    p::rep r;
    int a [3];
    r = new;
    a[p::GREEN] = r.lvl(p::HIGH, c);
    return a[p::RED] + (c == p::BLUE);
  endfunction
endclass
interface ifc;
  p::col_t c;
  function automatic bit hot();
    return c != p::RED;
  endfunction
  always_comb c = p::GREEN;
endinterface
module top;
  env e;
  ifc i();
  int k;
  initial begin
    e = new;
    k = uf(p::LOW);
    ut(p::HIGH);
  end
endmodule
