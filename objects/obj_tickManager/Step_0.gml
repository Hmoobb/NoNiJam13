tickTimer += delta_time /1000000; //delta_time é em microssegundos

if (tickTimer >= tickInterval)
{
    tickTimer -= tickInterval;
    run_tick();
}