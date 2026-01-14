<script>
	import Image from './ui/Image.svelte';
	import img from '$lib/assets/entry.jpg';
	import Accordion from './ui/Accordion.svelte';
</script>

<main style:background-image={`url("${img}")`}>
	<div class="container">
		<div class="text">
			<h1>Witamy w świecie Brukvach Fishing!</h1>

			Cieszymy się, że odwiedzasz naszą stronę poświęconą pasji, jaką jest wędkarstwo. W Brukvach
			Fishing znajdziesz wszystko, czego potrzebujesz, aby w pełni cieszyć się łowieniem ryb —
			niezależnie od tego, czy dopiero zaczynasz, czy jesteś doświadczonym wędkarzem. Stawiamy na
			sprawdzony sprzęt, wysoką jakość oraz prawdziwą pasję do natury i wody.

			<Accordion title={'Nasza oferta obejmuje:'}>
				<ul>
					<li>
						Wędki: szeroki wybór wędek spinningowych, gruntowych i spławikowych dostosowanych do
						różnych technik połowu.
					</li>

					<li>
						Kołowrotki: niezawodne i precyzyjne kołowrotki, które sprawdzą się w każdych warunkach.
					</li>

					<li>
						Przynęty i zanęty: skuteczne przynęty sztuczne oraz naturalne, które zwiększą twoje
						szanse na udany połów.
					</li>

					<li>
						Żyłki i plecionki: wytrzymałe i odporne materiały zapewniające pewność podczas holu
						ryby.
					</li>

					<li>
						Akcesoria wędkarskie: haczyki, spławiki, ciężarki, podbieraki i wszystko, co niezbędne
						nad wodą.
					</li>

					<li>
						Odzież i wyposażenie: komfortowa odzież wędkarska oraz praktyczne dodatki na każdą
						pogodę.
					</li>
				</ul>
			</Accordion>

			<Accordion title={'Dlaczego warto wybrać Brukvach Fishing?'}>
				<ul>
					<li>
						Pasja i doświadczenie: wędkarstwo to nasz styl życia — doradzamy na podstawie praktyki,
						nie teorii.
					</li>

					<li>Sprawdzony sprzęt: oferujemy produkty, które sami chętnie zabralibyśmy nad wodę.</li>

					<li>
						Szybka realizacja zamówień: wiemy, że sezon nie czeka — wysyłamy sprzęt tak szybko, jak
						to możliwe.
					</li>

					<li>
						Indywidualne podejście: pomagamy dobrać sprzęt idealnie dopasowany do twoich potrzeb i
						stylu łowienia.
					</li>
				</ul>
			</Accordion>
		</div>
		<div class="image-container">
			<Image src={img} alt={''} height={500} />
		</div>
	</div>
</main>

<style scoped>
	main {
		background-size: cover;
		background-size: 150%;
	}

	.container {
		display: flex;
		align-items: center;
		gap: 64px;
		padding: 32px;
		border-radius: 8px;
		color: var(--primary);
		backdrop-filter: blur(10px) brightness(80%);
		border: 1px solid var(--secondary);

		@media only screen and (max-width: 1200px) {
			flex-direction: column;
		}

		.image-container {
			width: 100%;
		}
	}

	.text {
		display: flex;
		flex-direction: column;
		gap: 32px;
		font-size: 18px;
		width: 100%;
	}
</style>
